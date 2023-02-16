From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE, unable to read dark/light color scheme preference
Date: Thu, 16 Feb 2023 10:02:33 +0000
Message-ID: <202810.c1432826434@nixpkgs.nixlore.dev>
In-Reply-To: <202810@nixpkgs.nixlore.dev>
References: <202810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202810#issuecomment-1432826434
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had `xdg-desktop-portal-gtk` added as well to the environment which caused the `qdbus` invocation mentioned above to return 0 in some cases. I'm guessing because the gtk backend was queried before the kde backend.

Now that I have removed it, I no longer get a 0 in response, but instead it doesn't change when the I change from light to dark and vice versa. Instead both `xdg-desktop-portal` and `plasma-xdg-desktop-portal-kde` need to be restarted in order to be able to "see" the scheme.

Basically this is what happens:

1. session starts with light theme
2. `qdbus` returns light (value 2)
3. change the scheme from light to dark via system settings
4. `qdbus` returns light (value 2)
5. restart the portal services
6. `qdbu` returns dark (value 1)
