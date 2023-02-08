From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Wed, 08 Feb 2023 00:10:21 +0000
Message-ID: <215158.c1421679061@nixpkgs.nixlore.dev>
In-Reply-To: <215158@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#issuecomment-1421679061
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to un-draft this, by the way.

And also, the squeak package has this weird limits.conf error, you should look into fixing it if it happens in your package.
it says it tries to do
```bash
cat <<END | sudo tee /etc/security/limits.d/squeak.conf
*      hard    rtprio  2
*      soft    rtprio  2
END
```
but obviously fails since that folder doesn't exist on nixos. not quite sure how we could fix it but i believe trying to look into it now should be productive. I know that `security.pam.loginLimits`/`security.pam.services.<name>.limits` exists and that we could change that using systemd services, but I'm not sure if there's a better way. Maybe if we can't, we should patch it not to do that or PR upstream to not do it.
