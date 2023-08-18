From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaka-packager: init at 2.6.1
Date: Fri, 18 Aug 2023 01:40:48 +0000
Message-ID: <231366.rc1297900735@nixpkgs.nixlore.dev>
In-Reply-To: <231366.patch.6aaaf8a00ce1@nixpkgs.nixlore.dev>
References: <231366@nixpkgs.nixlore.dev> <231366.patch.6aaaf8a00ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231366#discussion_r1297900735
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shaka-packager/default.nix b/pkgs/applications/video/shaka-packager/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://shaka-project.github.io/shaka-packager/html/";
> +    platforms = [ "aarch64-linux" "x86_64-linux" "x86_64-darwin" ];
> +    description = "Media packaging framework for VOD and Live DASH and HLS applications";
> +    license = lib.licenses.bsd3;
> +  };

```suggestion
  meta = {
    homepage = "https://shaka-project.github.io/shaka-packager/html/";
    description = "Media packaging framework for VOD and Live DASH and HLS applications";
    license = lib.licenses.bsd3;
    maintainers = with maintainers; [ ];
    platforms = [ "aarch64-linux" "x86_64-linux" "x86_64-darwin" ];
    sourceProvenance =  with lib.sourceTypes; [ binaryNativeCode ];
  };
```
