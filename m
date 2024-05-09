From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Thu, 09 May 2024 14:23:55 +0000
Message-ID: <243448.c2102766165@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2102766165
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FlafyDev looked a bit around the flutter repo to see where it does try to create the artifacts directory inside cache folder it seems the culprit might be this script [link](https://github.com/flutter/flutter/blob/607a3dad768d326fb9fb1ac24e6a2fc92303a6ab/packages/flutter_tools/bin/podhelper.rb#L56) . I did not manage to find any other ios reference in the source code.

I looked at the issue you closed and you said it gave you this error:
```
Error (Xcode): Target release_unpack_ios failed: Error: Flutter failed to create a directory at
"/nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/artifacts".
```
So I'm guessing this is the issue others get as well. It's basically "flutter doesn't use the correct cache directory when building for ios".

when building to ios it tries to use the unwrapped directory instead of the wrapped directory. The file you provided could be from where it gets the path to the incorrect cache directory (it was also mentioned in the past https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-1657041765)

could you also run `flutter build` with `-v`? It should print a stack trace for where it failed.

if it is in podhelper.rb like you mentioned, we can patch the 2 lines to use the FLUTTER_ROOT environment(like in this comment https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-1657126390). Or maybe figure out where it's calling the rb file and set the CWD for it?
