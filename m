From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: create a step-ca user
Date: Wed, 15 Dec 2021 21:00:14 +0000
Message-ID: <150886.c995209443@nixpkgs.nixlore.dev>
In-Reply-To: <150886@nixpkgs.nixlore.dev>
References: <150886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150886#issuecomment-995209443
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do need this code after adding a user?
> ```
>           # LocalCredential handles file permission problems arising from the use of DynamicUser.
>           LoadCredential = "intermediate_password:${cfg.intermediatePasswordFile}";
> ...
>           DynamicUser = true;
> ```

DynamicUser no but I think it does no harm and there may be cases where it's more secure (can't look at the docs right now).

LoadCredential would still be needed if the file is root owned. I expected that people would make the certificate files readable by any user and protect them with this password. Then the password file could be root owned and LoadCredential would load it. In hindsight this was probably a bad idea as  making the certificates (and especially encrypted private Keys) only readable by the service is way more secure.

Now we still have the issue with UID reuse I think but I don't think that's fixable
