From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Tue, 21 Feb 2023 07:35:17 +0000
Message-ID: <217249.rc1112660409@nixpkgs.nixlore.dev>
In-Reply-To: <217249.patch.3be2b599651b@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev> <217249.patch.3be2b599651b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#discussion_r1112660409
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -129,6 +133,7 @@
>  assert withImportd -> withCompression;
>  assert withCoredump -> withCompression;
>  assert withHomed -> withCryptsetup;
> +assert withHomed -> withPam;

I have a question on this one: what would be the preferred way to do something like that? Would it be what I have done in the change or something like this instead:
```suggestion
assert withHomed -> withCryptsetup && withPam;
```
