From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multiple windows of nemo closing together, turns out to be crashed
Date: Tue, 02 Jul 2024 03:18:33 +0000
Message-ID: <212740.c2201789616@nixpkgs.nixlore.dev>
In-Reply-To: <212740@nixpkgs.nixlore.dev>
References: <212740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212740#issuecomment-2201789616
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I totally forgot that. I'm using my patches for more than one year.
> 
> ```diff
> diff --git a/libnemo-private/nemo-icon-container.c b/libnemo-private/nemo-icon-container.c
> index 5ea40e6..bf5dd6e 100644
> --- a/libnemo-private/nemo-icon-container.c
> +++ b/libnemo-private/nemo-icon-container.c
> @@ -2738,7 +2738,7 @@ destroy (GtkWidget *object)
>  
>  	/* destroy interactive search dialog */
>  	if (container->details->search_window) {
> -		gtk_widget_destroy (container->details->search_window);
> +		//gtk_widget_destroy (container->details->search_window);
>  		container->details->search_window = NULL;
>  		container->details->search_entry = NULL;
>  	}
> ```

Thanks for the info. This does in fact fix it. It's worth noting for anyone who might travel this path in the future - the patch has to be applied to `cinnamon.nemo`, even if using `cinnamon.nemo-with-extensions`. 

*Totally didn't spend 45 minutes trying to figure out why it wasn't working just to figure that out*
