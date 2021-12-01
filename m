From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Wed, 01 Dec 2021 18:35:25 +0000
Message-ID: <102512.rc760469925@nixpkgs.nixlore.dev>
In-Reply-To: <102512.patch.aa691f07224b@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.patch.aa691f07224b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r760469925
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "decklink";
> +  major = "12.2";
> +  version = "${major}a12";
> +
> +  src = requireFile {
> +    name = "Blackmagic_Desktop_Video_Linux_${major}.tar.gz";
> +    url = "https://www.blackmagicdesign.com/support/download/33abc1034cd54cf99101f9acd2edd93d/Linux";
> +    sha256 = "62954a18b60d9040aa4a959dff30ac9c260218ef78d6a63cbb243788f7abc05f";

```suggestion
    sha256 = "62954a18b60d9040aa4a959dff30ac9c260218ef78d6a63cbb243788f7abc05f";
    message = ''
      Please download the file manually from the developers website:
      
      https://www.blackmagicdesign.com/support/download/33abc1034cd54cf99101f9acd2edd93d/Linux
      
      They want you to register your product, but you can also download
      the file without registration by clicking 'Download Only' in the
      bottom left corner of the dialog.
      
      Then add the downloaded file to the Nix store using:
      nix-store --add-fixed sha256 Blackmagic_Desktop_Video_Linux_12.2.tar.gz
      
      If you use Google Chrome or Chromium, you have to rename the
      file to end with tar.gz first.
    '';
    # Chromium specific issue: https://bugs.chromium.org/p/chromium/issues/detail?id=1275694
    # Remove hint when fixed.
```

Those instructions seem helpful.
