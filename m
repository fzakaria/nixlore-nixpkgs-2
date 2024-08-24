From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphical-session.target doesn't always start when running wayland sessions
Date: Sat, 24 Aug 2024 02:59:02 +0000
Message-ID: <169143.c2308010215@nixpkgs.nixlore.dev>
In-Reply-To: <169143@nixpkgs.nixlore.dev>
References: <169143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169143#issuecomment-2308010215
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a quick fix for this. You can launch your WMs in a wrapper called [UWSM](https://github.com/Vladimir-csp/uwsm).

This makes sure to start `graphical-session-pre.target` and `graphical-session.target`, and imports the necessary variables to systemd.

There's a ongoing PR for this option to be added on Nixpkgs.

https://github.com/NixOS/nixpkgs/pull/335625

You can test the PR by importing the module [like this](https://github.com/NixOS/nixpkgs/pull/335625#issuecomment-2298885767) or just copy paste the module and import in your NixOS configuration.

You must configure your Window Manager appropriately, https://github.com/NixOS/nixpkgs/pull/335625#issue-2472010546
