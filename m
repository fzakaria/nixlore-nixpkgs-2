From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression on master: a 'i686-linux' with features {} is required to build ..., but I am a 'x86_64-linux'
Date: Wed, 01 Jun 2022 22:03:11 +0000
Message-ID: <168192.c1144186060@nixpkgs.nixlore.dev>
In-Reply-To: <168192@nixpkgs.nixlore.dev>
References: <168192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168192#issuecomment-1144186060
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the bisect wasn't useful... I left it running with the kernel patches disabled but the problem commit it returned didn't make any sense. I'm re-running it with the kernel patches enabled, but that'll take even longer. In the meantime, all my configuration is here: https://github.com/mtoohey31/infra. The commands I'm running are: `nix flake lock --update-input nixpkgs && nixos-rebuild build --flake .#`, and that's on my system with the `zephyrus` hostname, so it should be building `.#nixosConfigurations.zephyrus`. The encrypted `secrets.nix` file might make it a pain to get things building, replacing it with something like the following might be enough to fix the issues there:

```nix
{
  userscripts = {};
  systems = {
    zephyrus = {
      ssh_port = 12345;
      system_ssh_public_key = "";
      user_ssh_public_key = "";
      username = "username";
      wg_ip = "";
    };
  };
}
```

(I know encrypting a plaintext file in a git repository isn't super secure, as you can see from the values above though, I'm only using it for security-by-obscurity-type things.)

Also, here's the metadata, if that's of any use:

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.17.7, NixOS, 22.05 (Quokka), 22.05.20220516.1d7db1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-21.11"`
 - nixpkgs: `/nix/store/57zwl7b883kkya60akvg6wssl1qkxwl5-source`
```
