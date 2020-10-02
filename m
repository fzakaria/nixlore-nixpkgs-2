From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: df location
Date: Fri, 02 Oct 2020 18:00:18 +0000
Message-ID: <99387.c702876685@nixpkgs.nixlore.dev>
In-Reply-To: <99387@nixpkgs.nixlore.dev>
References: <99387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99387#issuecomment-702876685
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so yeah, peeking at that erl file, this probably needs an issue filed against OTP upstream. I hope they don't have a specific reason they need to use absolute paths or something. An hackaround in the meantime could be to patch the my_cmd function to try to search PATH for the file name at the end of the path?

**Edit:** it's been pointed out to me that the simplest thing is to call binaries using /usr/bin/env - which will then have the PATH behaviour.
