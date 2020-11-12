From: "LuisChDev" <LuisChDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Amarok: no sound when trying to play files
Date: Thu, 12 Nov 2020 03:27:42 +0000
Message-ID: <103543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103543
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
As of 2020/11/11 on Nixos 20.09, Amarok does not output any sound.
opening it with `amarok --debug` and trying to play any file yields the following:

    amarok: BEGIN: void Playlist::PrettyListView::trackActivated(const QModelIndex&)
    amarok:   BEGIN: void Playlist::Actions::play(const QModelIndex&)
    amarok:     BEGIN: void Playlist::Actions::play(quint64, bool)
    amarok:       BEGIN: void EngineController::play(Meta::TrackPtr, uint, bool)
    amarok:         BEGIN: void EngineController::stop(bool, bool)
    WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
    WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
    amarok:         END__: void EngineController::stop(bool, bool) [Took: 0.003s]
    amarok:         [EngineController] play: bounded is  QObject(0x0) current "Floe"
    amarok:         [EngineController] Just a normal, boring track... :-P
    amarok:         BEGIN: void EngineController::playUrl(const QUrl&, uint, bool)
    WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
    amarok:           [EngineController] URL:  QUrl("file:///home/xyz/Music/foo/bar/Floe.mp3") "file:///home/xyz/Music/foo/bar/Floe.mp3"
    amarok:           [EngineController] Offset:  0
    WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
    WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
    amarok:         END__: void EngineController::playUrl(const QUrl&, uint, bool) [Took: 0.005s]
    amarok:       END__: void EngineController::play(Meta::TrackPtr, uint, bool) [Took: 0.009s]
    amarok:     END__: void Playlist::Actions::play(quint64, bool) [Took: 0.009s]
    amarok:   END__: void Playlist::Actions::play(const QModelIndex&) [Took: 0.009s]
    amarok: END__: void Playlist::PrettyListView::trackActivated(const QModelIndex&) [Took: 0.009s]

entering Settings > configure Amarok > Playback > Configure Phonon yields an empty pop up window:
![image](https://user-images.githubusercontent.com/24978009/98890800-cc70a600-246a-11eb-852e-7efa8676227f.png)

which might be the culprit.


**To Reproduce**
Steps to reproduce the behavior:
1. install Amarok from the current release, `nix-env -iA nixos.amarok` or declaratively, by placing `amarok` on `configuration.nix`, in `environment.systemPackages`.
2. open it.
3. play anything.

**Expected behavior**
playback, pop up notification.

**Screenshots**
Above.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@peterhoeg 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.75, NixOS, 20.09.1693.d12178b1c4a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09.1698.96052f35023"`
 - channels(xyz): `"amarok-unstable-2020-06-12, nixos-20.09.1693.d12178b1c4a, old-nixos-20.03.3232.18f8c1fe060, unstable-21.03pre250093.0da76dab4c2, my-packages"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: amarok
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103543
