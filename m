From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goverlay: init at 0.5.1
Date: Sat, 01 May 2021 22:58:07 +0000
Message-ID: <121422.c830706038@nixpkgs.nixlore.dev>
In-Reply-To: <121422@nixpkgs.nixlore.dev>
References: <121422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121422#issuecomment-830706038
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that the description of the checkboxes is not visible when the window is in focus.
>
>The UI looks squashed, but i can't resize the window.
>
> I use Pantheon desktop. Is it different for you?

Oh wow, that looks horrible. It's likely a problem with Pantheon / the Qt theme you have enabled. It looks like they try to force the fusion style in the [.desktop](https://github.com/benjamimgois/goverlay/blob/0.5/data/io.github.benjamimgois.goverlay.desktop) file, but it doesn't seem to apply :confused:. Maybe the dependency needs to be added explicitly? Although, I thought the Fusion theme was a Qt built-in, and I can't find anything separate in nixpkgs.

This is what it looks like for me:
![image](https://user-images.githubusercontent.com/382041/116796907-5b6f8a00-aaae-11eb-9a2d-39d334ded9bf.png)


> Should i be able to click the red button next to "Missing all dependencies"?

I would think not, but in the source it's defined as a button. It just doesn't do anything.

> When i click "RUN", glxgears and a spinning cube opens. The effects are not applied. That might be expected at this point.

  The preview for MangoHud won't work until MangoHud is updated to a version that uses the new layer name. vkBasalt only supports Vulkan, so you'll only see the effects applied on the LunarG preview. You'll also have to save your changes before you can view the effects and you'll have to install vkBasalt separately.

I suppose I can explicitly add the overlays as runtime dependencies with `VK_LAYER_PATH`, but I don't think we should be showing the overlays if they're not installed globally.

> When i globally enable mangohud, close the program and open it again, it's not enabled anymore.

Are you using home-manager? If you are then `~/.profile` will be read only, so the global enable options won't work. If you're not using home-manager then it should work, but you'll have to re-login before the option takes effect.

I also noticed that the selected vkBasalt effects aren't restored in the UI after restarting MangoHud, but this is an upstream issue since it only restores Toggle Key & Constrast Adaptive Sharpening settings: https://github.com/benjamimgois/goverlay/blob/master/overlayunit.pas#L3990-L3993
