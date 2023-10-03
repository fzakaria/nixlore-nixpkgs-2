From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeconnect-kde needs ports 1714:1764 open for udp and tcp
Date: Tue, 03 Oct 2023 07:36:32 +0000
Message-ID: <258690.c1744371731@nixpkgs.nixlore.dev>
In-Reply-To: <258690@nixpkgs.nixlore.dev>
References: <258690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258690#issuecomment-1744371731
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume you should try the module that exists, instead of adding the package manually, as the module does already open the firewall as requested. https://search.nixos.org/options?channel=23.05&from=0&size=50&sort=relevance&type=packages&query=kdeconnect.enable (added here: https://github.com/NixOS/nixpkgs/pull/63899 )

Edit: as additional context, if there is additional setup for a program needed, that likely then done in a nixos module, as environment.systemPackages just cann pull the derivation, but not alter other system settings.
So I would recommend, always check if there is a module before using environment.systemPackages (or the home variants). Same applies for home manager.
