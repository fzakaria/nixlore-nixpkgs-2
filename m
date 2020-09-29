From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megapixels: init at 0.14.0
Date: Tue, 29 Sep 2020 06:24:15 +0000
Message-ID: <98479.c700477460@nixpkgs.nixlore.dev>
In-Reply-To: <98479@nixpkgs.nixlore.dev>
References: <98479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98479#issuecomment-700477460
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to 0.9.0. More buttons have been added, one of them for opening the last taken image and the photo directory in their default applications. This silently fails on my phone. Will look into it more when I got NixOS on it. The code in question looks e.g. like this:

```c
sprintf(uri, "file://%s", last_path); /* path to a JPEG file */
if(!g_app_info_launch_default_for_uri(uri, NULL, &error)){
	g_printerr("Could not launch image viewer: %s\n", error->message);
}
```
