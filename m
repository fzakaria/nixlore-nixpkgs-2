From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4: init at 2020.1.1991450
Date: Thu, 20 Aug 2020 21:21:44 +0000
Message-ID: <95103.rc474279788@nixpkgs.nixlore.dev>
In-Reply-To: <95103.rc474264685@nixpkgs.nixlore.dev>
References: <95103@nixpkgs.nixlore.dev> <95103.rc474264685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95103#discussion_r474279788
X-GitHub-Login: veprbl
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

I also only found licenses for the dependencies, but downloading from the official site seems to require agreeing with EULA[1]. I would think the change to `p4v.meta.license` is warranted as well.

[1] https://www.perforce.com/terms-use#eula
