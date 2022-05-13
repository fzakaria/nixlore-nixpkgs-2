From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix -qt build
Date: Fri, 13 May 2022 17:54:01 +0000
Message-ID: <172451.c1126299902@nixpkgs.nixlore.dev>
In-Reply-To: <172451@nixpkgs.nixlore.dev>
References: <172451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172451#issuecomment-1126299902
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>>> +  inherit (lib)
>> +    flatten flip
>> +    concatMapStrings concatMapStringsSep concatStringsSep
>> +    getDev getLib
>> +    optional optionals optionalString;
>>
>> Please revert this. Maintaining this list instead of writing lib. is not an improvement.
>
>We have 3 ways we can deal with stuff in lib:
>
>1. `with lib;` to just pull everything in
>2. not pulling in anything but instead using `lib.whatEver`
>3. explicitly declaring what we use by `inherit (lib) whatEver;`
>
>Now, option 1 is terrible but option 3 is superior for the following reason: it explicitly lists what we are pulling in for the same reason that we don’t just pass `pkgs` but list what else is needed. It’s closer to the principle of least surprise.
>
>Now, you may prefer to not do it that way. And that’s OK of course. But in the absence of any formal style guide that covers this *and* the fact that the package maintainer doesn’t have an issue with it, we’re just going to leave it as-is.
>>
>> +  buildInputs = with xorg; [
>>
>> Can we move with xorg to xorg packages only?
>
>Good point.
>
>> +  configureFlags = lib.optional (!withHelp) “–without-help”;
>> +    ++ [
>
>Good catch
>
>Rebuilding libreoffice is a pain, so I think the 2nd and 3rd points should just be addressed when this package is next bumped.

Presumably point 2 is not changing the output path? If that change is applied, then if 3 changes the output path, maybe a comment would give a chance not to forget by the next bump
