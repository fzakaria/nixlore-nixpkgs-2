From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox fails to load cursors on Wayland
Date: Sat, 24 Dec 2022 08:55:33 +0000
Message-ID: <207339.c1364490553@nixpkgs.nixlore.dev>
In-Reply-To: <207339@nixpkgs.nixlore.dev>
References: <207339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207339#issuecomment-1364490553
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out what was wrong on my end. I had the default icon theme set in ~/{xdg_data_home}/.icons along with the cursor files linked there. But the cursor files were not in my {xdg_data_dirs}. The regression seems to be that it doesn't load cursor files from {xdg_data_home} (or .icons) anymore. But still reads the default icon theme name. Thus, I fixed it by making sure the cursor files were also linked into xdg_data_dirs. I'll keep this for other people to find though.
