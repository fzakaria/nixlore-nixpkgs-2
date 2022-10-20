From: "DGollings" <DGollings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Thu, 20 Oct 2022 19:18:16 +0000
Message-ID: <184511.c1286023954@nixpkgs.nixlore.dev>
In-Reply-To: <184511@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#issuecomment-1286023954
X-GitHub-Login: DGollings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry if this is the wrong spot, I'm not sure how to report issues in Nixpkgs yet

but @SuperSandro2000 , if I try to use `playwright.browsers`, As in (shortened)
```nix
let
  unstable = import
    (builtins.fetchTarball https://github.com/nixos/nixpkgs/tarball/89e49d87d378267e4f66a5ddd50c14a6f7182404)
    {
      config = config.nixpkgs.config;
    };
in
{
    packages = with pkgs; [
       unstable.playwright.browsers
       ];
}
```

I get an error:
```
building '/nix/store/gyz142lks7crm27jvm4ljy0j62x6pa6m-playwright-browsers.drv'...
jq: error: Could not open file /nix/store/hhaf80gxjh7421dxfsg0qcixxf94dbk1-playwright-driver-1.27.1/share/playwright-driver/package/browsers.json: No such file or directory
```

'Fixed' it using a 
```
cd /nix/store/hhaf80gxjh7421dxfsg0qcixxf94dbk1-playwright-driver-1.27.1/
mkdir -p share/playwright-driver/package/
cp package/browsers.json share/playwright-driver/package
```

But I doubt that's correct, any idea what could be wrong? Is it my usage?
