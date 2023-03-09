From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 09 Mar 2023 13:26:07 +0000
Message-ID: <216245.rc1131029480@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1130707329@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1130707329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1131029480
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/howdy/howdy.patch b/pkgs/applications/system/howdy/howdy.patch
> @@ -0,0 +1,155 @@
> [...]
> + config_path = "/etc/howdy"
> + 
> + # Test if at lest 1 of the data files is there and abort if it's not
> +-if not os.path.isfile(config_path + "/dlib-data/shape_predictor_5_face_landmarks.dat"):
> ++if not os.path.isfile("@PATH@/dlib-data/shape_predictor_5_face_landmarks.dat"):
> + 	print(_("Data files have not been downloaded, please run the following commands:"))
> +-	print("\n\tcd " + config_path + "/dlib-data")
> ++	print("\n\tcd " + "@PATH@/dlib-data")

I hope `@HOWDYPATH@` is fine.
