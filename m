From: "34j" <34j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET workloads fail to install
Date: Thu, 27 Feb 2025 03:24:43 +0000
Message-ID: <226107.c2686757386@nixpkgs.nixlore.dev>
In-Reply-To: <226107@nixpkgs.nixlore.dev>
References: <226107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226107#issuecomment-2686757386
X-GitHub-Login: 34j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Above workaround and the one posted on discourse no longer works due to a change in sdk wrapper and folder structure
> 
> Use following package directly: pkgs.dotnetCorePackages.dotnet_8.sdk
> 
> No workaround is needed if you use it.
> 
> This package works the same way as the workaround did. I’ve been using it without any issues.

While the docs also seems to recommend using `pkgs.dotnetCorePackages` (https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/dotnet.section.md#dotnet-sdk-vs-dotnetcorepackagessdk-dotnet-sdk-vs-dotnetcorepackagessdk) and I can confirm that `dotnet workload install` works if using `pkgs.dotnetCorePackages`, I found that some workloads in `dotnet-sdk_9` are missing in `pkgs.dotnetCorePackages.dotnet_9.sdk`.

```shell
$ nix-shell -p dotnetCorePackages.dotnet_9.sdk

$ dotnet workload search

ワークロード ID                   説明                                          
------------------------------------------------------------------------
aspire                      .NET Aspire SDK                             
wasi-experimental           workloads/wasi-experimental/description     
wasi-experimental-net8      workloads/wasi-experimental-net8/description
wasm-experimental           .NET WebAssembly 実験的ツール                     
wasm-experimental-net7      workloads/wasm-experimental-net7/description
wasm-experimental-net8      workloads/wasm-experimental-net8/description
wasm-tools                  .NET WebAssembly ビルドツール                     
wasm-tools-net6             .NET WebAssembly ビルド　ツール                    
wasm-tools-net7             .NET WebAssembly ビルド　ツール                    
wasm-tools-net8             .NET WebAssembly ビルド　ツール                    

$ nix-shell -p dotnet-sdk_9

$ dotnet workload search

ワークロード ID                   説明                                                  
--------------------------------------------------------------------------------
android                     .NET SDK Workload for building Android applications.
aspire                      .NET Aspire SDK                                     
macos                       .NET SDK Workload for building macOS applications.  
maui-android                .NET MAUI SDK for Android                           
maui-tizen                  .NET MAUI SDK for Tizen                             
maui-windows                .NET MAUI SDK for Windows                           
wasi-experimental           workloads/wasi-experimental/description             
wasi-experimental-net8      workloads/wasi-experimental-net8/description        
wasm-experimental           .NET WebAssembly 実験的ツール                             
wasm-experimental-net7      workloads/wasm-experimental-net7/description        
wasm-experimental-net8      workloads/wasm-experimental-net8/description        
wasm-tools                  .NET WebAssembly ビルドツール                             
wasm-tools-net6             .NET WebAssembly ビルド　ツール                            
wasm-tools-net7             .NET WebAssembly ビルド　ツール                            
wasm-tools-net8             .NET WebAssembly ビルド　ツール 
```

Therefore it seems that the only workaround is to use [`dotnet-install.sh`](https://learn.microsoft.com/en-us/dotnet/core/install/linux-scripted-manual#scripted-install)
