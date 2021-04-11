From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk.frameworks: cleanup, add missing frameworks, fix dependency structure
Date: Sun, 11 Apr 2021 16:30:29 +0000
Message-ID: <118906.rc611213171@nixpkgs.nixlore.dev>
In-Reply-To: <118906.patch.0a729b1b371e@nixpkgs.nixlore.dev>
References: <118906@nixpkgs.nixlore.dev> <118906.patch.0a729b1b371e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118906#discussion_r611213171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
> @@ -7,109 +7,121 @@
> [...]
> +  DirectoryService        = { inherit libobjc; };
> +  DiscRecording           = { inherit libobjc CoreServices IOKit Foundation; };
> +  DiscRecordingUI         = { inherit DiscRecording Carbon Cocoa; };
>    DiskArbitration         = { inherit IOKit; };
> -  EventKit                = {};
> -  ExceptionHandling       = {};
> -  FWAUserLib              = {};
> +  EventKit                = { inherit Foundation CoreLocation AppKit AddressBook; };

```suggestion
  EventKit                = { inherit AddressBook AppKit CoreLocation Foundation; };
```
