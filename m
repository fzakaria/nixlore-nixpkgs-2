From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrbk: Use sudo or doas based on configuration
Date: Sat, 01 Oct 2022 15:06:12 +0000
Message-ID: <191974.c1264391845@nixpkgs.nixlore.dev>
In-Reply-To: <191974@nixpkgs.nixlore.dev>
References: <191974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191974#issuecomment-1264391845
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late update. I didn't find time last weekend. 

Now that I've looked at it again, there would actually be a problem: It would actually be a major security hole, to add the ssh keys specified in the sshAccess option to the root user instead of the btrbk user. So we would actually need to have a btrbk user and sudo/doas rules and then the local systemd service might as well just use sudo.

I can adjust the module to throw an error if neither sudo not doas is installed which it should've probably done so since the beginning, but I can't see this work without a btrbk user.
