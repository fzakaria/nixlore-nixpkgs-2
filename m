From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Fri, 14 Apr 2023 04:20:38 +0000
Message-ID: <201027.c1507904633@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1507904633
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> New problem: Linux ARM engine artifacts do not ship in the SDK release archive. Is there a way to grab them manually in a reproducible manner? If not, we may need to drop ARM support until #212328 is complete.

`ec975089acb540fc60752606a3d3ba809dd1528b` is the engine version for the flutter 3.7.9. you can get it from `bin/internal/engine.version`

The command `gsutil ls -r gs://flutter_infra_release/flutter/ec975089acb540fc60752606a3d3ba809dd1528b`

returns the following:

```
...

gs://flutter_infra_release/flutter/ec975089acb540fc60752606a3d3ba809dd1528b/linux-arm64-debug/:
gs://flutter_infra_release/flutter/ec975089acb540fc60752606a3d3ba809dd1528b/linux-arm64-debug/linux-arm64-flutter-gtk.zip

gs://flutter_infra_release/flutter/ec975089acb540fc60752606a3d3ba809dd1528b/linux-arm64-profile/:
gs://flutter_infra_release/flutter/ec975089acb540fc60752606a3d3ba809dd1528b/linux-arm64-profile/linux-arm64-flutter-gtk.zip

gs://flutter_infra_release/flutter/ec975089acb540fc60752606a3d3ba809dd1528b/linux-arm64-release/:
gs://flutter_infra_release/flutter/ec975089acb540fc60752606a3d3ba809dd1528b/linux-arm64-release/linux-arm64-flutter-gtk.zip

gs://flutter_infra_release/flutter/ec975089acb540fc60752606a3d3ba809dd1528b/linux-arm64/:
gs://flutter_infra_release/flutter/ec975089acb540fc60752606a3d3ba809dd1528b/linux-arm64/artifacts.zip
gs://flutter_infra_release/flutter/ec975089acb540fc60752606a3d3ba809dd1528b/linux-arm64/font-subset.zip
gs://flutter_infra_release/flutter/ec975089acb540fc60752606a3d3ba809dd1528b/linux-arm64/linux-arm64-flutter-gtk.zip

...
```

I think this means we have to download each of the zip files and extract them in the `bin/cache/artifacts/engine/xx` directory where xx is the folder before the `:`

It doesn't seem `linux-arm64-debug` is required to be downloaded.

We probably want to download all of these in the same FOD derivation instead of fetchzip individually, otherwise there would be a lot of hashes to change for every flutter update. 

To download you change the gs:// to https://storage.googleapis.com/
like this: https://storage.googleapis.com/flutter_infra_release/flutter/ec975089acb540fc60752606a3d3ba809dd1528b/linux-arm64/linux-arm64-flutter-gtk.zip
