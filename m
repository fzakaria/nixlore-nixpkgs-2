From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq-desktop: Add UI scale option
Date: Mon, 12 Dec 2022 20:00:12 +0000
Message-ID: <205153.r1214258226@nixpkgs.nixlore.dev>
In-Reply-To: <205153@nixpkgs.nixlore.dev>
References: <205153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205153#pullrequestreview-1214258226
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I didn't test the UI scale option because I don't have the appropriate hardware. But I confirm that by default the original functionality remains intact.

For anyone who may wish to modify the default JAVA_TOOL_OPTIONS, you can use `builtins.filter` to remove an option and list concatenation to add one:

```
(bisq-desktop.override {
  javaToolOptsFunc = orig: (builtins.filter (opt: opt != "-XX:MinHeapFreeRatio=5") orig) ++ [ "-XX:MinHeapFreeRatio=10" ];
})
```

However, keep in mind that when changing an existing option there's the potential for breakage in the event that a default option changes. That's because the filter would no longer match and therefore the original value would be silently left intact. It's possible to mitigate this some what by matching with a regular expression or a substring.

Reviewed-by: emmanuelrosa <emmanuelrosa@users.noreply.github.com>
