From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Soundtouch building with -Ofast causes numpy warnings
Date: Fri, 31 Mar 2023 16:54:23 +0000
Message-ID: <224097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224097
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When Pitivi is run, the following warning will be logged to console:
```
/nix/store/0xhlg0vi0y8m5lxsm8khcqqma8rmy2jr-python3.10-numpy-1.24.2/lib/python3.10/site-packages/numpy/core/getlimits.py:518: UserWarning: The value of the smallest subnormal for <class 'numpy.float64'> type is zero.
  setattr(self, word, getattr(machar, word).flat[0])
/nix/store/0xhlg0vi0y8m5lxsm8khcqqma8rmy2jr-python3.10-numpy-1.24.2/lib/python3.10/site-packages/numpy/core/getlimits.py:89: UserWarning: The value of the smallest subnormal for <class 'numpy.float64'> type is zero.
  return self._float_to_str(self.smallest_subnormal)
```
### Steps To Reproduce

Steps to reproduce the behavior:

1. Run Pitivi
2. Click _New_ button
3. Click _Import_ button in the _Media Library_ and choose some video file.
4. Drag the video thumbnail from the _Media Library_ to the timeline.
5. Observe the warning.

### Expected behavior

No such warning should be produced.

###  Possible solutions

- Patch soundtouch to not build `-Ofast`.
  - Might cause slowness.
- Have `gst_all_1.gst-plugins-bad` use an overridden version built without `-Ofast`.
  - Might cause issues when “fast” version is also linked.
- Ignore the warning.
  - Do not have the expertise to tell if it actually causes issues. Apparently, it can lead to [non-convergence of some algorithms](https://simonbyrne.github.io/notes/fastmath/#flushing_subnormals_to_zero).

### Additional context

- [Apparently](https://moyix.blogspot.com/2022/09/someones-been-messing-with-my-subnormals.html), “when `-ffast-math` is enabled, the compiler will link in a constructor that sets the FTZ/DAZ flags whenever the library is loaded — even on shared libraries, which means that any application that loads that library will have its floating point behavior changed for the whole process.” :vomiting_face:
- Pitivi just [patches soundtouch](https://gitlab.gnome.org/GNOME/pitivi/-/merge_requests/452#note_1710912) to not use `-Ofast` for their Flatpak build.
- I have opened an issue in soundtouch repo and they suggested this [should not be a problem for audio applications](https://codeberg.org/soundtouch/soundtouch/issues/12#issuecomment-857779) but Pitivi does video and who knows if the changed semantics does not e.g. break video encoding – it sounds to me awfully close to nasal daemons territory.

### Notify maintainers

cc @orivej

### Metadata

Nixpkgs 8f40f2f90b9c9032d1b824442cfbbe0dbabd0dbd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224097
