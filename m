From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud service: erroneous extraOptions parsing/conversion
Date: Sun, 31 Mar 2024 14:35:41 +0000
Message-ID: <252445.c2028775311@nixpkgs.nixlore.dev>
In-Reply-To: <252445@nixpkgs.nixlore.dev>
References: <252445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252445#issuecomment-2028775311
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. As you have already discovered, when specifying the extra config in Nix, you have to quote the entire key if it includes a dot:

    ```nix
    extraOptions = {
      "filelocking.enabled" = true;
    }
    ```

    This is not particularly obvious, but this is absolutely the intended behaviour. Maybe there is some room for documentation.

2. The NixOS module generates the JSON correctly and then the conversion from JSON to PHP is done using PHP built-in functions, so if there were any bugs, they would be in the PHP standard library and not here. There are no bugs though: the backslash in single-quoted string literals _can_ and should be escaped, since it _does_ have a special meaning there.
    
    > Since [PHP does not evaluate](https://www.php.net/manual/en/language.types.string.php#language.types.string.syntax.single) special chars within single quoted strings, the double backslashes `\\` are treated literally.

    The page that you linked quite literally says:

    > To specify a literal backslash, double it (`\\`),

    and then gives an example of:
    
    ```php
    // Outputs: You deleted C:\*.*?
    echo 'You deleted C:\\*.*?';
    ```
