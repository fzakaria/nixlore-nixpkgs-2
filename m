From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New GCE NixOS images can't be listed
Date: Wed, 05 May 2021 11:06:45 +0000
Message-ID: <121789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121789
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since [the switch](https://github.com/NixOS/nixpkgs/commit/606b49721f3b7a9240a0c736cb57bc36d180c705#diff-c7581d93cb5c1b13830fff28f556fb812944d6939c3ba79276397f623c7e5c4b) away from the `nixos-cloud-images` bucket for NixOS images, the images can't be listed anymore:

**To Reproduce**
Steps to reproduce the behavior:
```
❯ gcloud compute images list --uri --project nixos-cloud --no-standard-images
ERROR: (gcloud.compute.images.list) Some requests did not succeed:
 - Required 'compute.images.list' permission for 'projects/nixos-cloud'
```

```
❯ gsutil ls -l gs://nixos-cloud
BucketNotFoundException: 404 gs://nixos-cloud bucket does not exist.
```

**Expected behavior**
The `gcloud` command above should return a list of images, namely (at the moment) 20.09.

**Additional context**
20.09 is still available on the `nixos-cloud-images` bucket:

```
❯ gsutil ls -l gs://nixos-cloud-images
 291081495  2015-02-24T08:00:47Z  gs://nixos-cloud-images/nixos-14.12.323.91643074-x86_64-linux.raw.tar.gz
 287705475  2015-02-27T10:33:45Z  gs://nixos-cloud-images/nixos-14.12.471.1f09b77-x86_64-linux.raw.tar.gz
 311234775  2015-09-18T19:41:02Z  gs://nixos-cloud-images/nixos-15.09.406.5cd5fe3-x86_64-linux.raw.tar.gz
 311387788  2015-09-23T08:16:28Z  gs://nixos-cloud-images/nixos-15.09.425.7870f20-x86_64-linux.raw.tar.gz
 397747554  2020-05-03T20:14:47Z  gs://nixos-cloud-images/nixos-20-03-1639-73e73c7d6b5.raw.tar.gz
 397547630  2020-05-06T23:51:28Z  gs://nixos-cloud-images/nixos-20-03-1757-404fef90dee.raw.tar.gz
 300627279  2016-05-25T09:43:01Z  gs://nixos-cloud-images/nixos-image-16.03.847.8688c17-x86_64-linux.raw.tar.gz
 219901551  2017-05-02T12:53:43Z  gs://nixos-cloud-images/nixos-image-17.03.1082.4aab5c5798-x86_64-linux.raw.tar.gz
 262259697  2018-04-06T08:33:24Z  gs://nixos-cloud-images/nixos-image-18.03.131802.4b4bbce199d-x86_64-linux.raw.tar.gz
 262216695  2018-04-20T08:51:05Z  gs://nixos-cloud-images/nixos-image-18.03.132021.c0c5571ec1a-x86_64-linux.raw.tar.gz
 314671625  2018-05-30T17:32:19Z  gs://nixos-cloud-images/nixos-image-18.03.132536.fdb5ba4cdf9-x86_64-linux.raw.tar.gz
 261463897  2018-04-06T08:52:03Z  gs://nixos-cloud-images/nixos-image-18.03.git.207b429-x86_64-linux.raw.tar.gz
 344473043  2018-11-16T09:16:51Z  gs://nixos-cloud-images/nixos-image-18.09.1228.a4c4cbb613c-x86_64-linux.raw.tar.gz
 343988660  2018-11-22T19:22:50Z  gs://nixos-cloud-images/nixos-image-18.09.git.51076ed-x86_64-linux.raw.tar.gz
 398897148  2021-02-09T15:36:41Z  gs://nixos-cloud-images/nixos-image-20.03.3324.929768261a3-x86_64-linux.raw.tar.gz
 428773598  2021-03-19T15:38:07Z  gs://nixos-cloud-images/nixos-image-20.09.3505.12d9950bf47-x86_64-linux.raw.tar.gz
 427319071  2021-03-19T22:08:44Z  gs://nixos-cloud-images/nixos-image-20.09.3531.3858fbc08e6-x86_64-linux.raw.tar.gz
 399916806  2021-02-09T15:56:12Z  gs://nixos-cloud-images/nixos-image-21.03.git.6bf223c82e0-x86_64-linux.raw.tar.gz
TOTAL: 18 objects, 5961213787 bytes (5.55 GiB)
```

But since this is apparently deprecated, I'm not relying on these images anymore.

**Notify maintainers**

cc @AmineChikhaoui 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121789
