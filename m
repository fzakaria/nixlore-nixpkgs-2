From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 04 Oct 2022 13:34:48 +0000
Message-ID: <194310.rc986874527@nixpkgs.nixlore.dev>
In-Reply-To: <194310.patch.e28c49d86d43@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.patch.e28c49d86d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r986874527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl-impersonate/default.nix b/pkgs/tools/networking/curl-impersonate/default.nix
> @@ -1,27 +1,190 @@
> [...]
> +    '';
> +
> +    preFixup = ''
> +      # If libnssckbi.so is needed, link libnssckbi.so without needing nss in closure
> +      if grep -F nssckbi $out/lib/libcurl-impersonate-*${stdenv.hostPlatform.extensions.sharedLibrary}; then
> +        ln -s ${p11-kit}/lib/pkcs11/p11-kit-trust${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libnssckbi${stdenv.hostPlatform.extensions.sharedLibrary}
> +        ${lib.optionalString (stdenv.hostPlatform.parsed.kernel.execFormat == lib.systems.parse.execFormats.elf)
> +          "patchelf --add-needed libnssckbi${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libcurl-impersonate-*${stdenv.hostPlatform.extensions.sharedLibrary}"}

I would move stdenv.hostPlatform.extensions.sharedLibrary to an alias in a let in to make the string block a bit shorter and cleaner
