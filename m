From: "digitalnotions" <digitalnotions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM doesn't work with fingerprint login (fprintd)
Date: Fri, 14 Jul 2023 14:18:25 +0000
Message-ID: <239770.c1635932265@nixpkgs.nixlore.dev>
In-Reply-To: <239770@nixpkgs.nixlore.dev>
References: <239770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239770#issuecomment-1635932265
X-GitHub-Login: digitalnotions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fingerprint login is working fine for me. Did you enroll fingerprints using `fprintd-enroll`?

My issue is that while fingerprint login works fine, if I try to use the password there's a very long delay. I believe this is due to a delay in a timeout of the fingerprint and then it accepts the password. 

My hypothesis is that the first couple of lines need to be reversed in many of the auth files. For example in `/etc/pam.d/kde`, I currently have:

```
# Account management.
account required pam_unix.so

# Authentication management.
auth sufficient /nix/store/d438ss528yz53y28kf1s2apm49irwjh7-fprintd-1.94.2/lib/security/pam_fprintd.so
auth sufficient pam_unix.so nullok  likeauth try_first_pass
```

I believe that under the `# Authentication management` section, those lines should be reversed such that the `pam_unix.so` line is above the `pam_fprintd.so` line.

The same holds true for `/etc/pam.d/login` where the `pam_fprintd.so` is above the `pam_unix.so`.
