From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: init at 1.0.3
Date: Wed, 11 Oct 2023 21:37:06 +0000
Message-ID: <259224.c1758582545@nixpkgs.nixlore.dev>
In-Reply-To: <259224@nixpkgs.nixlore.dev>
References: <259224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259224#issuecomment-1758582545
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We definitely do not want anything under $out/bin that’s not an executable. Instead, copy those to $out/share and then patch up the executable to look in the right spot. I haven’t looked at how the program looks up its resources and the stuff in ui, but it might be possible to just wrap the executable and fiddle with PYTHON_PATH in the wrapper.

This is the line I've added which patches the script with the correct path:

    # Patch OneDriveGUI.py so DIR_PATH poitns to shared files location
    sed -i "s|\(DIR_PATH = \)os.path.*|\1'$out/share/OneDriveGUI'|" src/OneDriveGUI.py
