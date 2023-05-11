From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 2.19.6 -> 3.0.0
Date: Thu, 11 May 2023 14:50:15 +0000
Message-ID: <231083.c1544129401@nixpkgs.nixlore.dev>
In-Reply-To: <231083@nixpkgs.nixlore.dev>
References: <231083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231083#issuecomment-1544129401
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/flutter

I have added a wrapper script around `git` that is used when calling `pub get` to spoof revision results.

This solution, however, has the following drawbacks:

- Users must remember to use the `doPubGet` function to make `pub get` calls (though this will be done for them when using provided builders like `buildFlutterApplication`)
- The wrapper logic is coupled tightly with Pub's internal revision checking method. If the command Pub runs changes even slightly, this could break.

Does anyone have any ideas for other ways to fix this issue? If not, this may be the best workaround. I don't think it's possible to modify the files in .git to fake a commit hash.
