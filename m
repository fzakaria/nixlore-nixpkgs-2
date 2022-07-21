From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE chromium based systems cannot attach files after sleep - report empty files everywhere
Date: Thu, 21 Jul 2022 15:10:00 +0000
Message-ID: <164685.c1191604118@nixpkgs.nixlore.dev>
In-Reply-To: <164685@nixpkgs.nixlore.dev>
References: <164685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164685#issuecomment-1191604118
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the pointer

I now found out that plasma creates (AND DOES NOT UPDATE) a file called `.config/plasma-localerc`, which still contained old wrong local information. Concretely I had configured en_DE.UTF-8 which unfortunately does not exist

Also my zsh somehow always grabs these wrong locales despite they are perfectly fine in the config and also in bash... debugging where these come from was not successful which is really upsetting.

I will try to debug a bit further but it seems the best workaround to fix this is to setup a clean home directory and reconfigure everything...
