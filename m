From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Tue, 06 Dec 2022 12:36:56 +0000
Message-ID: <201859.c1339261299@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1339261299
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Great! 

I tried it, unnamed module error vanish but still some
`java.lang.NoSuchMethodError` errors. I guess because `bisq-desktop`
derivation right now is not source-built, it is using a debian
prebuilt-binary built with openjdk15.

Maybe I can try source building approach again. I tho nixpkgs
toolchain has improved since last attempt.

Thanks for point me on track on this.
cc: @emmanuelrosa

> From: Thiago Kenji Okada ***@***.***>
> Date: Tue,  6 Dec 2022 03:37:36 -0800
>
>> I could migrate `bisq-desktop` to latest `openjdk`/`javafx` supported version, `15` (also in EOL). I need to make changes to get `openjdk15` compile again in `nixpkgs`, it is broken right now. 
>> 
>> Also tested `bisq-desktop` with `openjdk17` but, of course, some JavaFX libraries crash.
>> 
>> I guess I'll need two PR, one for `openjdk15`, one for `bisq-desktop`. Is it ok?
>> 
>> cc: @emmanuelrosa 
>
> If it works with `openjdk15`, it is very likely it will work in `openjdk17` with a little more work. Generally the issue is the encapsuled classes that  is now prohibited to access, but you can always pass `--add-opens` to the classes you need to access to fix it.
--
