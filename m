From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] plasma5: printer dialog not working
Date: Sun, 18 Oct 2020 04:38:53 +0000
Message-ID: <98536.c711115649@nixpkgs.nixlore.dev>
In-Reply-To: <98536@nixpkgs.nixlore.dev>
References: <98536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98536#issuecomment-711115649
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `qtquickcontrols2` is added to almost everything.

I spent the night looking into this, it seems like each kdeApplication has the needed qt framework. HOWEVER, the issue seems to only appear in the system tray's widgets. For some reason, these widgets do not inherit the "QML2_PLUGIN_PATH" from the user or from the wrapped programs.
