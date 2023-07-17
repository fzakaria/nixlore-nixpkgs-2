From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installShellFiles: ensure shell completion has more than 256 bytes
Date: Mon, 17 Jul 2023 12:08:44 +0000
Message-ID: <239587.rc1265254930@nixpkgs.nixlore.dev>
In-Reply-To: <239587.patch.743bac741806@nixpkgs.nixlore.dev>
References: <239587@nixpkgs.nixlore.dev> <239587.patch.743bac741806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239587#discussion_r1265254930
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/install-shell-files.sh b/pkgs/build-support/setup-hooks/install-shell-files.sh
> @@ -219,6 +219,12 @@ installShellCompletion() {
>          else
>              install -Dm644 -T "$arg" "$outPath"
>          fi || return
> +        # Sanity check file size to avoid assuming completion has succeed but it generate an invalid file.

Add a parameter/flag to mkDerivation or something like that to ignore this check, or something to change the fileSize threshold 

There are edge cases that the size is intentionally smaller like terraform.
