From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet-sdk (NET SDK 6.0.300) fails to build under combinePackages on master
Date: Mon, 17 Oct 2022 17:18:07 +0000
Message-ID: <196439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196439
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/34lzsjyy7962j9ikpdank6whnp089999-dotnet-core-combined.drv' failed with exit code 1;
       last 3 log lines:
       > created 10 symlinks in user environment
       > cp: cannot stat '/nix/store/a5x48hb982y79kkh39n8wh16b62vi1iz-dotnet-sdk-6.0.401/LICENSE.txt': No such file or directory
       > cp: cannot stat '/nix/store/a5x48hb982y79kkh39n8wh16b62vi1iz-dotnet-sdk-6.0.401/ThirdPartyNotices.txt': No such file or directory
       For full logs, run 'nix log /nix/store/34lzsjyy7962j9ikpdank6whnp089999-dotnet-core-combined.drv'.
```


```
  environment.systemPackages = with pkgs;
    [ 
     ...
      (with dotnetCorePackages; combinePackages [
         dotnet-sdk
      ])
     ...
   ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196439
