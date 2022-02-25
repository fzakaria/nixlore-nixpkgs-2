From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwgen_secure: fix missing words.txt
Date: Fri, 25 Feb 2022 15:43:16 +0000
Message-ID: <161585.r893843856@nixpkgs.nixlore.dev>
In-Reply-To: <161585@nixpkgs.nixlore.dev>
References: <161585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161585#pullrequestreview-893843856
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Never got the `nix run` syntax to work, but @LunNova gave a nice tip with the `nix shell` syntax.

So below is a test I believe shows it worked on my PC too! (As it should, since it's Nix):
```
[2022-02-25 16:38:45] 1 x10an14@home-desktop:~
-> $ nix run github:peterhoeg/nixpkgs/f1b5163b50b431c1c10970f7c7c9264be9fac970#spwgen w
error: cannot find flake attribute 'github:peterhoeg/nixpkgs/f1b5163b50b431c1c10970f7c7c9264be9fac970#spwgen'
[2022-02-25 16:39:09] 1 x10an14@home-desktop:~
-> $ nix run github:peterhoeg/nixpkgs/f/pwgen_secure#spwgen w
error: cannot find flake attribute 'github:peterhoeg/nixpkgs/f/pwgen_secure#spwgen'
[2022-02-25 16:40:27] 1 x10an14@home-desktop:~
-> $ nix shell github:peterhoeg/nixpkgs/f1b5163b50b431c1c10970f7c7c9264be9fac970
error: flake 'github:peterhoeg/nixpkgs/f1b5163b50b431c1c10970f7c7c9264be9fac970' does not provide attribute 'packages.x86_64-linux.defaultPackage.x86_64-linux', 'legacyPackages.x86_64-linux.defaultPackage.x86_64-linux' or 'defaultPackage.x86_64-linux'
[2022-02-25 16:41:24] 1 x10an14@home-desktop:~
-> $ nix shell github:peterhoeg/nixpkgs/f1b5163b50b431c1c10970f7c7c9264be9fac970#pwgen-secure
[2022-02-25 16:41:41] 0 x10an14@home-desktop:~
-> $ type -a spwgen
spwgen is /nix/store/qixa6wy5ahdr0m7bm3rx0i73xcx9zfzd-pwgen-secure-0.9.1/bin/spwgen
spwgen is /home/x10an14/.nix-profile/bin/spwgen
spwgen is /run/current-system/sw/bin/spwgen
[2022-02-25 16:41:47] 0 x10an14@home-desktop:~
-> $ spwgen w
deligation clench-built paraphoniac twofer bullionism nasillate Vorlage tendersome Non-baptist atomically arthrorrhagia diastaltic vibraharpist Antimasonic Sheri Hejazi
[2022-02-25 16:41:52] 0 x10an14@home-desktop:~
-> $ spwgen w
stalkiness trunkfuls doesn't miffing self-governed missyllabifying approbator Beauvoir myelin Opulaster Pharbitis myelomere nirvana duennas throwbacks esothyropexy
[2022-02-25 16:41:54] 0 x10an14@home-desktop:~
-> $
exit
[2022-02-25 16:41:57] 0 x10an14@home-desktop:~
-> $ spwgen w
Traceback (most recent call last):
  File "/nix/store/78ym0d5b4ik3rrni53cqrfpyky9hxbvh-pwgen-secure-0.9.1/bin/.spwgen-wrapped", line 123, in <module>
    r.render_password()
  File "/nix/store/78ym0d5b4ik3rrni53cqrfpyky9hxbvh-pwgen-secure-0.9.1/lib/python3.9/site-packages/pwgen_secure/rpg.py", line 361, in render_password
    passwords.append(self.generate_password())
  File "/nix/store/78ym0d5b4ik3rrni53cqrfpyky9hxbvh-pwgen-secure-0.9.1/lib/python3.9/site-packages/pwgen_secure/rpg.py", line 352, in generate_password
    return self.generate_pass_phrase()
  File "/nix/store/78ym0d5b4ik3rrni53cqrfpyky9hxbvh-pwgen-secure-0.9.1/lib/python3.9/site-packages/pwgen_secure/rpg.py", line 323, in generate_pass_phrase
    with open(word_list_path) as infile:
FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/78ym0d5b4ik3rrni53cqrfpyky9hxbvh-pwgen-secure-0.9.1/lib/python3.9/site-packages/pwgen_secure/words.txt'
[2022-02-25 16:42:02] 1 x10an14@home-desktop:~
-> $
```

Reviewed-by: x10an14 <x10an14@users.noreply.github.com>
