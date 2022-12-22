From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 22 Dec 2022 01:53:24 +0000
Message-ID: <201562.rc1055008500@nixpkgs.nixlore.dev>
In-Reply-To: <201562.patch.a0393ca30c4a@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.patch.a0393ca30c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1055008500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  postFixup = ''
> +    patchelf --set-rpath "${lib.makeLibraryPath buildInputs }:$(patchelf --print-rpath $out/bin/osqueryd)" "$out/bin/osqueryd"
> +  '';
> +
> +  passthru.tests.osquery = nixosTests.osquery;
> +
> +  meta = with lib; {
> +    description = "SQL powered operating system instrumentation, monitoring, and analytics. The system controls table is not included as it does not presently compile with the Nixpkgs toolchain. For more information, refer to https://github.com/osquery/osquery/issues/7823";

```suggestion
    description = "SQL powered operating system instrumentation, monitoring, and analytics.";
    longDescription = ''
      The system controls table is not included as it does not presently compile with glibc >= 2.32. For more information, refer to https://github.com/osquery/osquery/issues/7823
     '';
```
