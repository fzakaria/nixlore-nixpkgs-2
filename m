From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Sun, 21 Mar 2021 20:54:47 +0000
Message-ID: <113994.c803658322@nixpkgs.nixlore.dev>
In-Reply-To: <113994@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#issuecomment-803658322
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you restart calibre-web service after you copied your DB to the VM? 

I rebooted the vm and same happens

>  it simply resets the setting if it can't find valid Calibre DB at the specified path

hum that's nasty -- could we check (for example with calibredb, or simply with `test -d`) in preStart that the declaratively configured database is valid and if it is not make the service fail?
something like 
` test -d ${calibreLibrary} || { echo "invalid library at ${calibreLibrary}"; exit 1; }`
