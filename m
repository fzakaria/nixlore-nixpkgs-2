From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] steam: many fixes
Date: Thu, 24 Feb 2022 02:44:47 +0000
Message-ID: <157907.c1049439815@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907#issuecomment-1049439815
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a bit of bash (mostly `jq`, actually) code that may be useful for working on steam packaging issues. It searches the full output of `Help > System Information` (wait for the full json output to be generated, then right click and `Copy all text to clipboard`) for objects with non-empty `issues` keys, and shows only the skeleton of the output with those objects:
```bash
xclip -o -selection clipboard | tr -d '\r' | jq -sR '[capture("\"(?<name>[^\n]+)\" information:\n(?<json>{.+?\n})\n";"mg") | {"\(.name)": .json | fromjson}] | add | . as $input | reduce paths(objects | select(has("issues")) | select (.issues | length > 0)) as $path ({};setpath($path;$input | getpath($path)))' -C | less -R
```
