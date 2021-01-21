From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: init at 4.0.2
Date: Thu, 21 Jan 2021 20:55:24 +0000
Message-ID: <107405.c764936165@nixpkgs.nixlore.dev>
In-Reply-To: <107405@nixpkgs.nixlore.dev>
References: <107405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107405#issuecomment-764936165
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Not sure if this is an issue with the vulkan package, but `nixpkgs#vulkan-loader.dev` lists a non-existing `includedir` in `vulkan.pc`:

```
includedir=/nix/store/42qxa7x1v13c6bmbsl0cs94cicpygqma-vulkan-loader-1.2.162.0-dev/include
```

This is causing lots of directory-not-found warnings when building, but it does build. However, gstreamer applications fail to run because of a missing `playbin` element. 

*edit* PR to fix `vulkan-loader` here: https://github.com/NixOS/nixpkgs/pull/108890
