From: "cmars" <cmars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to `nixos-rebuild switch` on 21.11; HTTP 403 downloading a blob from Intel
Date: Fri, 01 Apr 2022 23:47:29 +0000
Message-ID: <166886.c1086416717@nixpkgs.nixlore.dev>
In-Reply-To: <166886@nixpkgs.nixlore.dev>
References: <166886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166886#issuecomment-1086416717
X-GitHub-Login: cmars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, figured out how to get past this by removing intel-ocl. Commenting it out for example fixes it:

```
  hardware.opengl = {
    enable = true;
    driSupport = true;
    extraPackages = with pkgs; [ vaapiIntel libvdpau-va-gl vaapiVdpau ]; # intel-ocl ];
  };
```

So this is perhaps a problem with the link in that particular package?
