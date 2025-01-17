From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Fri, 17 Jan 2025 16:41:11 +0000
Message-ID: <195231.c2598758761@nixpkgs.nixlore.dev>
In-Reply-To: <195231@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#issuecomment-2598758761
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Looks like you didn't [enable cors](https://vikunja.io/docs/config-options/#0--cors) for your instance.

If you only want to allow connections from Vikunja desktop, you need to enable at least `http://localhost:45735` (if that port is taken, it will try `port++` until it finds one that's free). Since you're using openid auth, you'll need to make sure that the provider allows redirects back to that host as well.

I was able to verify that the desktop app works with [the demo](https://try.vikunja.io).
