From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sage: Black canvas output when using threejs viewer in jupyter notebook
Date: Sat, 17 Apr 2021 20:28:48 +0000
Message-ID: <118806.c821882921@nixpkgs.nixlore.dev>
In-Reply-To: <118806@nixpkgs.nixlore.dev>
References: <118806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118806#issuecomment-821882921
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sage (even 9.3) uses `THREE.Geometry` [0], which was deprecated in Three.js r125 [1]. Sage 9.3 pins threejs-sage to version r122, so I changed your derivation to use the same version used upstream.

I've included your changes in my Sage 9.3 branch [2] and 3D graphics in Jupyter notebooks work fine there, many thanks! I copied authorship data from a pull request of yours, but I can change that if you prefer.

I haven't tried to backport the patch to Sage 9.2, but it should be doable. The only thing to keep in mind is that Sage 9.2 greps `three.min.js` for the version because (unlike `threejs-sage`) there is no `version` file at the project root. This also broke in r125 because the minified version didn't match the regexp (see #113603); r122 should be fine but watch out for minification oddities. 

[0] https://github.com/sagemath/sage/blob/develop/src/sage/ext_data/threejs/threejs_template.html#L89
[1] https://github.com/mrdoob/three.js/pull/21031
[2] https://github.com/collares/nixpkgs/tree/sage-9.3rc1
