From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add new Google Cloud image for the current release
Date: Sat, 18 Dec 2021 03:57:27 +0000
Message-ID: <117021.c997138252@nixpkgs.nixlore.dev>
In-Reply-To: <117021@nixpkgs.nixlore.dev>
References: <117021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117021#issuecomment-997138252
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the list up-to-date? The Google Cloud web console complains that the object doesn't exist, and I cannot list the buckets with gsutil:

```
$ gsutil ls -l gs://nixos-cloud
BucketNotFoundException: 404 gs://nixos-cloud bucket does not exist.
$ gsutil ls -l gs://nixos-cloud-images
ServiceException: 401 Anonymous caller does not have storage.objects.list access to the Google Cloud Storage bucket.
```

This can be a security issue, because I think unused bucket names can be taken by anyone.

The situation seems like a mess - We have 3 buckets mentioned in this list and [the wiki](https://nixos.wiki/wiki/Install_NixOS_on_GCE): `nixos-images`, `nixos-cloud-images`, `nixos-cloud`, each controlled by unknown people with some containing out-dated images.

Edit: I have registered `gs://nixos-cloud` to prevent it from being taken by other people. PM on on Matrix to transfer ownership of the bucket (also see the dev channel).
