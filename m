From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuview: init at 2.12.1
Date: Mon, 21 Mar 2022 13:17:38 +0000
Message-ID: <162765.rc831094920@nixpkgs.nixlore.dev>
In-Reply-To: <162765.rc830520372@nixpkgs.nixlore.dev>
References: <162765@nixpkgs.nixlore.dev> <162765.rc830520372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162765#discussion_r831094920
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/yuview/disable_version_check.patch b/pkgs/applications/video/yuview/disable_version_check.patch
> @@ -0,0 +1,15 @@
> +diff --git a/YUViewLib/src/common/Typedef.h b/YUViewLib/src/common/Typedef.h
> +--- a/YUViewLib/src/common/Typedef.h
> ++++ b/YUViewLib/src/common/Typedef.h
> +@@ -212,12 +212,7 @@ private:
> + #define YUVIEW_VERSION "Unknown"
> + #endif
> + 
> +-#ifndef YUVIEW_HASH

`YUVIEW_HASH` is defined in the qt project file: 

https://github.com/IENT/YUView/blob/168a55cb980f78bad907a28e2b7a0a2da84b1622/YUViewLib/YUViewLib.pro#L41-L44

We could patch it and remove it there, but I think the current patch is more clear on what it does.
