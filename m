From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/writeTextFile: fix for names with spaces
Date: Mon, 07 Mar 2022 14:18:00 +0000
Message-ID: <162246.r901749353@nixpkgs.nixlore.dev>
In-Reply-To: <162246@nixpkgs.nixlore.dev>
References: <162246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162246#pullrequestreview-901749353
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm worried about the usage of the escaped text in a quoted context. For example, you do `target=${escapeShellArgs name}` and then use it as `"$target"`. Are there possibilities where the added quotes interfere with the escaping? For example:

```sh
echo \  # Prints a space
echo "\ " # Prints a backslash and a space
```
