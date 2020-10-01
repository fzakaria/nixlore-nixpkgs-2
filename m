From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd depends on different derivation of systemd
Date: Thu, 01 Oct 2020 08:43:24 +0000
Message-ID: <98094.c701986107@nixpkgs.nixlore.dev>
In-Reply-To: <98094@nixpkgs.nixlore.dev>
References: <98094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98094#issuecomment-701986107
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestion would be to patch `sd_path_lookup_*` in `libsystemd` to not refer to these paths that are causing trouble. So that we can reintroduce `systemd.lib`.    The patch sounds rather non-invasive to me, given that most `paths` that `sd_path_*` exposes are not valid on NixOS _anyway_ 

Thoughts @edolstra @flokli  ?  I know we want to keep our patch count low, as it makes maintenance a lot more streamlined (thanks for the work on that @flokli. As a result we have a lot quicker updates). But this one sounds minimally invasive (just wrap the calls around an `#ifdef` with bogus implementations)  and will solve a lot of headaches.  This would make the patch almost always cleanly apply and I don't mind carrying it in our tree.
