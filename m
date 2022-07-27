From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Detecting Malicious Unicode in Source Code and Pull Requests
Date: Wed, 27 Jul 2022 08:18:40 +0000
Message-ID: <182890.c1196409463@nixpkgs.nixlore.dev>
In-Reply-To: <182890@nixpkgs.nixlore.dev>
References: <182890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182890#issuecomment-1196409463
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually semgrep doesn't support nix lang yet but https://github.com/haveyoudebuggedit/trojansourcedetector is more general


`.trojansourcedetector.json`
```
{
  "exclude": [
    ".git/**"
  ],
  "detect_unicode": false,
  "detect_bidi": true
}
```

```
{"name":"bidirectional control character","file":"pkgs/applications/emulators/yuzu/yuzu-free-icons.patch","line":482,"column":113,"details":"Arabic Letter Mark control character"}
{"name":"bidirectional control character","file":"pkgs/development/libraries/glibc/2.34-master.patch.gz","line":25,"column":351,"details":"Arabic Letter Mark control character"}
{"name":"bidirectional control character","file":"pkgs/development/libraries/glibc/2.34-master.patch.gz","line":176,"column":381,"details":"Arabic Letter Mark control character"}
{"name":"bidirectional control character","file":"pkgs/development/libraries/glibc/2.34-master.patch.gz","line":549,"column":14,"details":"Arabic Letter Mark control character"}
{"name":"bidirectional control character","file":"pkgs/development/libraries/glibc/2.34-master.patch.gz","line":771,"column":199,"details":"Arabic Letter Mark control character"}
{"name":"bidirectional control character","file":"pkgs/development/libraries/glibc/2.34-master.patch.gz","line":855,"column":1337,"details":"Arabic Letter Mark control character"}
```

the yuzu patch has a bunch of png data so that's likely fine. glibc patch.gz is probably also fine
