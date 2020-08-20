From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4: init at 2020.1.1991450
Date: Thu, 20 Aug 2020 21:10:42 +0000
Message-ID: <95103.rc474274713@nixpkgs.nixlore.dev>
In-Reply-To: <95103.rc474264685@nixpkgs.nixlore.dev>
References: <95103@nixpkgs.nixlore.dev> <95103.rc474264685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95103#discussion_r474274713
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $f
> +    done
> +  '';
> +
> +  meta = {
> +    description = "Perforce Command-Line Client";
> +    homepage = "https://www.perforce.com";
> +    license = lib.licenses.unfreeRedistributable;

This was copied from `p4v`.  Unfortunately all I can find are licenses for dependencies (e.g. boost), which are all free.  I'll change it to `unfree`.

Perhaps we should consider changing p4v as well?
