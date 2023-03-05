From: "rafa-dot-el" <rafa-dot-el@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZAP Proxy always recreate config file
Date: Sun, 05 Mar 2023 20:21:16 +0000
Message-ID: <219737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219737
X-GitHub-Login: rafa-dot-el
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to an error on the initialization script, ZAP proxy always recreate the config file.

https://github.com/NixOS/nixpkgs/blob/4af296ac91cb15a8c9d6083e5dfa9908c4264857/pkgs/tools/networking/zap/default.nix#LL26C31-L26C31

Tilde `~` inside quotes `"` is always interpreted as a literal and never expanded to `$HOME`.

Reference: https://pubs.opengroup.org/onlinepubs/009604599/utilities/xcu_chap02.html#tag_02_02_03

> Enclosing characters in double-quotes ( "" ) shall preserve the literal value of all characters within the double-quotes, with the exception of the characters dollar sign, backquote, and backslash, as follows:
>
> $
>     The dollar sign shall retain its special meaning introducing parameter expansion (see [Parameter Expansion](https://pubs.opengroup.org/onlinepubs/009604599/utilities/xcu_chap02.html#tag_02_06_02)), a form of command substitution (see [Command Substitution](https://pubs.opengroup.org/onlinepubs/009604599/utilities/xcu_chap02.html#tag_02_06_03)), and arithmetic expansion (see [Arithmetic Expansion](https://pubs.opengroup.org/onlinepubs/009604599/utilities/xcu_chap02.html#tag_02_06_04)).
>
>     The input characters within the quoted string that are also enclosed between "$(" and the matching ')' shall not be affected by the double-quotes, but rather shall define that command whose output replaces the "$(...)" when the word is expanded. The tokenizing rules in [Token Recognition](https://pubs.opengroup.org/onlinepubs/009604599/utilities/xcu_chap02.html#tag_02_03) , not including the alias substitutions in [Alias Substitution](https://pubs.opengroup.org/onlinepubs/009604599/utilities/xcu_chap02.html#tag_02_03_01) , shall be applied recursively to find the matching ')'.
>
>     Within the string of characters from an enclosed "${" to the matching '}', an even number of unescaped double-quotes or single-quotes, if any, shall occur. A preceding backslash character shall be used to escape a literal '{' or '}'. The rule in [Parameter Expansion](https://pubs.opengroup.org/onlinepubs/009604599/utilities/xcu_chap02.html#tag_02_06_02) shall be used to determine the matching '}' .
> `
>     The backquote shall retain its special meaning introducing the other form of command substitution (see [Command Substitution](https://pubs.opengroup.org/onlinepubs/009604599/utilities/xcu_chap02.html#tag_02_06_03)). The portion of the quoted string from the initial backquote and the characters up to the next backquote that is not preceded by a backslash, having escape characters removed, defines that command whose output replaces "`...`" when the word is expanded. Either of the following cases produces undefined results:
>
>         A single-quoted or double-quoted string that begins, but does not end, within the "`...`" sequence
>
>         A "`...`" sequence that begins, but does not end, within the same double-quoted string
>
> \
>     The backslash shall retain its special meaning as an escape character (see [Escape Character (Backslash)](https://pubs.opengroup.org/onlinepubs/009604599/utilities/xcu_chap02.html#tag_02_02_01)) only when followed by one of the following characters when considered special:
>
>         $   `   "   \   <newline>

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the package `zap`
2. Run it, change some configuration (as for example theme) and close it
3. Run it again, it will reset to the default configuration

### Expected behavior
Maintain the old configuration if it is present on `${HOME}/.ZAP` folder.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219737
