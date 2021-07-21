From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong characters in `etc."xyz".source` causes system crash / unbootable system
Date: Wed, 21 Jul 2021 20:34:59 +0000
Message-ID: <130935.c884481604@nixpkgs.nixlore.dev>
In-Reply-To: <130935@nixpkgs.nixlore.dev>
References: <130935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130935#issuecomment-884481604
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the problem is https://github.com/NixOS/nixpkgs/blob/ef9be9288ba44656f5b9b9f0f64ff50dcfd3f1c2/nixos/modules/system/etc/etc.nix#L19-L24, which just passes these variables as a list of strings to a derivation, which then uses `toString` to turn the list into an string to be a variable value in bash. `toString` notably concatenates entries with a `" "`. Here's the bash that receives these, after having went through `toString`:
https://github.com/NixOS/nixpkgs/blob/ef9be9288ba44656f5b9b9f0f64ff50dcfd3f1c2/nixos/modules/system/etc/make-etc.sh#L5-L13

And reading this into a bash array will split elements with both `\n` _and_ ` `

So, with two etc paths, one sourced at `/hello\nthere` and another at `/foo`
- Nix passes `sources = [ "/hello\nthere" "/foo" ]`
- The derivation turns this into `"/hello\nthere /foo"` via `toString`
- Bash reads this into an array via `sources_=$($sources)`, ending up with `sources_=(/hello there /foo)`
- This is three elements, not two!

So, finally, the for loop in bash assumes that there's a one-to-one mapping for each of the `sources_`, `targets_`, etc. arrays. But this extra entry that was introduced messes this up, causing all etc entries from a certain point on to be mismatched with their sources!

Check this mess out:
```
$ cat configuration.nix
{
  fileSystems."/".device = "/o";
  boot.loader.grub.device = "nodev";

  environment.etc."hello".source = "/hello\nthere";
}
$ nix-build '<nixpkgs/nixos>' --arg configuration ./configuration.nix -A system
/nix/store/wzd40nwjhi0yps66vkbjvcgcnxvcaz38-nixos-system-nixos-21.11pre-git
$ cat result/etc/os-release
passwd:    files systemd
group:     files systemd
shadow:    files

hosts:     files mymachines dns myhostname
networks:  files

ethers:    files
services:  files
protocols: files
rpc:       files
```
`/etc/os-release` contains the contents that should normally be in `/etc/nsswitch.conf`!
