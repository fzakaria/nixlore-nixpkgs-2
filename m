From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 10081 packages disapeared from packages.json
Date: Fri, 19 Feb 2021 08:26:19 +0000
Message-ID: <110348.c781918028@nixpkgs.nixlore.dev>
In-Reply-To: <110348@nixpkgs.nixlore.dev>
References: <110348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110348#issuecomment-781918028
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Well it must've happened on January 16th

It did appear in Repology on 16. January, but our channel take some time after a commit was done. So i would check like the 9. Jan..

There was a successful channel evaluation on 2021-01-07.

Channel evaluation: https://hydra.nixos.org/build/134563331 (f211631c1cb3e94828c7650b5d12c1e5a89e0e16)
packages file: https://hydra.nixos.org/build/134563595
```
[davidak@gaming:~/Downloads]$ nix run nixpkgs.brotli -c brotli --decompress packages-2021-01-07.json.br 

[davidak@gaming:~/Downloads]$ jq '.packages | length' packages-2021-01-07.json 
78766
```
https://hydra.nixos.org/build/134705011 (257cbbcd3ab7bd96f5d24d50adc807de7c82e06d)
https://hydra.nixos.org/build/134703692
```
[davidak@gaming:~/Downloads]$ jq '.packages | length' packages-2021-01-10.json 
78849
```
https://hydra.nixos.org/build/135156379 (b3616bd96400ce0252c241d76fcafb64389defc6)
https://hydra.nixos.org/build/135155191
```
[davidak@gaming:~/Downloads]$ jq '.packages | length' packages-2021-01-16.json
69776
```
https://hydra.nixos.org/build/135174384 (68398d2dd50efc2d878bf0f83bbc8bc323b6b0e0)
https://hydra.nixos.org/build/135174479
```
[davidak@gaming:~/Downloads]$ jq '.packages | length' packages-2021-01-17.json 
69784
```
Latest unstable channel evaluation:

https://hydra.nixos.org/build/137005286 (6b1057b452c55bb3b463f0d7055bc4ec3fd1f381)
https://hydra.nixos.org/build/137004487
```
[davidak@gaming:~/Downloads]$ jq '.packages | length' packages-2021-02-17.json 
70202
```
So **the number of packages decreased by 8,990** between 2021-01-07 (f211631c1cb3e94828c7650b5d12c1e5a89e0e16) and 2021-01-16 (b3616bd96400ce0252c241d76fcafb64389defc6).

There was this change of **emacsPackages** to `packages-config.nix` on 2021-01-13 (https://github.com/NixOS/nixpkgs/pull/107152)
```
# get only the package names
[davidak@gaming:~/Downloads]$ jq '.packages | keys' packages-2021-01-07.json >packages-2021-01-07.txt

# see the diff
[davidak@gaming:~/Downloads]$ meld packages-2021-01-07.txt packages-2021-01-16.txt
```
And **it's indeed the emacs packages that are missing** on 2021-01-16!

![Screenshot from 2021-02-19 10-07-04](https://user-images.githubusercontent.com/91113/108483188-b4df5f80-729a-11eb-9924-76a9a9541d4e.png)

Number of `emacs2[67]Packages`:
```
[davidak@gaming:~/Downloads]$ egrep 'emacs2[67]Packages' packages-2021-01-07.txt | wc -l
10081
```
Number of packages that are in `packages-2021-01-07.txt` but not in `packages-2021-01-16.txt`:
```
[davidak@gaming:~/Downloads]$ diff packages-2021-01-07.txt packages-2021-01-16.txt | grep '<' | wc -l
10466
```
Full list: https://gist.github.com/davidak/8bee60e5485259b42a21d9b7916093da

For example `emacs26Packages.abgaben`. It does not exist in packages-2021-02-17.json.
```
[davidak@gaming:~/Downloads]$ jq '.packages | keys' packages-2021-02-17.json | grep abgaben

```
It does exist today in the search: https://search.nixos.org/packages?channel=unstable&show=emacs26Packages.abgaben&from=0&size=50&sort=relevance&query=abgaben

But not on Repology: https://repology.org/projects/?search=abgaben&maintainer=&category=&inrepo=nix_unstable&notinrepo=&repos=&families=&repos_newest=&families_newest=

We should really be consistent here. The packages that nix can install from nixpkgs channel, search.nixos.org and Repology should be identical!

@adisbladis @garbas
