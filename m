From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Tue, 21 Jun 2022 19:42:44 +0000
Message-ID: <158486.rc903002429@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc901013733@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc901013733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r903002429
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -0,0 +1,199 @@
> [...]
> +          fi
> +        fi
> +      done < <(find "$out" -mindepth 1 -type l -name "*singularity*" -print0)
> +      for filePath in "$out"/share/*-completion/completions/singularity; do
> +        if [ -e "$filePath" ]; then
> +          rm "$filePath"
> +        fi
> +      done

I have modified the misleading comment. It's actually not a single symlink, but a bunch of them.
The removal should be more specific anyway.
