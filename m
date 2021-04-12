From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 12 Apr 2021 18:48:32 +0000
Message-ID: <119110.c818046507@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-818046507
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is also the problem how we want interpret the options. In my opinion

redis.createLocally decides whether redis is enabled locally.

enableUnixSocket decides whether a socket connection is used (independent of createLocally)

otherwise (enableUnixSocket == false) we connect using host and port

passwordFile is always used if it is set.


Then I think my changes are correct and easier to read (although there may be something strange with how peertube reads the configuration - I don't know)
