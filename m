From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Thu, 30 Mar 2023 13:52:56 +0000
Message-ID: <221862.rc1153300665@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1149881205@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1149881205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1153300665
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/001-patch-wrapper.patch b/pkgs/applications/editors/pulsar/001-patch-wrapper.patch
> @@ -0,0 +1,28 @@
> [...]
> + 
> +-  #Will allow user to get context menu on cinnamon desktop enviroment
> +-  #Add a check to make sure that DESKTOP_SESSION is set before attempting to grep it
> +-  #expr substr is expecting 3 arguments string, index, length
> +-  #If grep doesnt find anything is provides an empty string which causes the expr: syntax error: missing argument after '8' error - see pulsar-edit/pulsar#174
> +-  #Im also not quite sure why they used grep instead of simply [ "${DESKTOP_SESSION}" == "cinnamon" ]
> +-  if [ -n "${DESKTOP_SESSION}" ] && [ "$(expr substr $(printenv | grep 'DESKTOP_SESSION=') 17 8)" == "cinnamon" ]; then
> +-    #This local path is almost assuredly wrong as it shouldnt exist in a standard install

Turns out, the wrapper script does the install... But it's not provided in the pre-built tarball. I just went out of my way to get the upstream action and install manually
