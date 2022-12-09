From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq-desktop: Add UI scale option
Date: Fri, 09 Dec 2022 10:13:37 +0000
Message-ID: <205153.r1211431515@nixpkgs.nixlore.dev>
In-Reply-To: <205153@nixpkgs.nixlore.dev>
References: <205153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205153#pullrequestreview-1211431515
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There could be a number of JAVA_TOOL_OPTIONS that a user may wish to set.

Instead of the "ui-scale" attribute, you can have a "javaToolOptsFunc" attribute which is a function that gets called with the attribute set:

`{ "-XX:+UseG1GC" = null;  "-XX:MaxHeapFreeRatio" = 10; "-XX:MinHeapFreeRatio" = 5;  "-XX:+UseStringDeduplication" = null; }`

... and returns a new attribute set to represent the JAVA_TOOL_OPTIONS. By default, said function would simply return its input. But users can use the function to make changes to JAVA_TOOL_OPTIONS.

`(bisq-desktop.override { javaToolOptsFunc = defaults: defaults // { "-Dglass.gtk.uiScale" = "1.0";}; })`

That attribute set can then be converted into the JAVA_TOOL_OPTIONS string.
