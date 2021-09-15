From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.ement: init at unstable-2021-09-08
Date: Wed, 15 Sep 2021 01:57:53 +0000
Message-ID: <137909.c919635986@nixpkgs.nixlore.dev>
In-Reply-To: <137909@nixpkgs.nixlore.dev>
References: <137909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137909#issuecomment-919635986
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how I'm using it right now:
```

(use-package ement
  :config
  (progn
    (require 'ement-room-list)

    ;; Work around issue in builtin function
    (defun ement--resize-image (image max-width max-height)
      "Return a copy of IMAGE set to MAX-WIDTH and MAX-HEIGHT.
    IMAGE should be one as created by, e.g. `create-image'."
      ;; It would be nice if the image library had some simple functions to do this sort of thing.
      (when image
        (let ((new-image (cl-copy-list image)))
          (when (fboundp 'imagemagick-types)
            ;; Only do this when ImageMagick is supported.
            ;; FIXME: When requiring Emacs 27+, remove this (I guess?).
            (setf (image-property new-image :type) 'imagemagick))
          (setf (image-property new-image :max-width) max-width
                (image-property new-image :max-height) max-height)
          new-image)))
    ))
```
