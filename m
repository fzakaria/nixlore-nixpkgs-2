From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/generic-extlinux-compatible: Add specialisations to boot menu
Date: Thu, 29 Dec 2022 23:01:41 +0000
Message-ID: <207779.c1367625175@nixpkgs.nixlore.dev>
In-Reply-To: <207779@nixpkgs.nixlore.dev>
References: <207779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207779#issuecomment-1367625175
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used "variation" since that's what the `initScript` boot loader module was using. I changed it to be more consistent with the rest of the extlinux menu labels. It should now just be "nixos-$generation-$specialisation", whereas a non-specialisation label would be "nixos-$generation".

Thanks for the catch, I removed the date variables. I also moved menu generation for specialisations into the addEntry function itself, that way the code for it is just in one place.
