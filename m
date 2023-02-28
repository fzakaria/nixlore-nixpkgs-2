From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use old versions of terraform
Date: Tue, 28 Feb 2023 15:56:32 +0000
Message-ID: <218617.c1448429070@nixpkgs.nixlore.dev>
In-Reply-To: <218617@nixpkgs.nixlore.dev>
References: <218617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218617#issuecomment-1448429070
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the official way is, but I use the `pkgs.mkTerraform` function to generate the versions I need:

```
  environment.systemPackages = with pkgs;
    let
      terraform-1_0_4 = pkgs.mkTerraform {
        version = "1.0.4";
        sha256 = "09g0ln247scv8mj40gxhkij0li62v0rjm2bsgmvl953aj7g3dlh1";
        vendorSha256 = "07pzqvf9lwgc1fadmyam5hn7arlvzrjsplls445738jpn61854gg";
      };
    in
  [
    terraform-1_0_4
  ];
```

Hopefully that helps.
