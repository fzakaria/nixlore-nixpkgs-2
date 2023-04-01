From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monica: init at 4.0.0 & nixos-module
Date: Sat, 01 Apr 2023 17:55:16 +0000
Message-ID: <224212.c1493057776@nixpkgs.nixlore.dev>
In-Reply-To: <224212@nixpkgs.nixlore.dev>
References: <224212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224212#issuecomment-1493057776
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rembo10 I have used your changes as a base for this PR
I tried to address @ambroisie remarks, but I wasn't sure about some of them:

> Should artisan be added to systemPackages?
> What's the use-case for this script exactly?
> If it is similar to paperless's manage.py script, can we do the same thing that is done in that module and simply write a wrapper in the service's data directory?

No idea

> letting the user choose the db

I'm not convinced about that one, especially since MySQL is the only DB officially supported

> Can DynamicUser be used instead?

I have tried to, but I couldn't get it to work. Three different services require the same user. We have control over two of them, but the third one is `phpfpm` and I don't think I can modify it to make it use `DynamicUser`

```
    ln -s ${dataDir}/.env $out/.env
    ln -s ${dataDir}/storage $out/storage
``` 
> might fail due to build sandbox

I think that's a good point, but I'm not sure how to address it. I can't find a way to set the data directory in Monica config. Maybe we will have to patch upstream?

Edit: [this file](https://github.com/monicahq/monica/blob/main/config/filesystems.php) is probably the one we'd have to edit
